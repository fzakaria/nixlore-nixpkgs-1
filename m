From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: OpenXr software refuses to launch/render
Date: Tue, 11 Mar 2025 07:02:24 +0000
Message-ID: <387590.c2712889941@nixpkgs.nixlore.dev>
In-Reply-To: <387590@nixpkgs.nixlore.dev>
References: <387590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387590#issuecomment-2712889941
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openvrpaths.vrpath before wivrn being used
```json
{
	"config" : 
	[
		"/home/misty/.local/share/Steam/config"
	],
	"external_drivers" : null,
	"jsonid" : "vrpathreg",
	"log" : 
	[
		"/home/misty/.local/share/Steam/logs"
	],
	"runtime" : 
	[
		"/home/misty/.local/share/Steam/steamapps/common/SteamVR"
	],
	"version" : 1
}
```

openvrpaths.path after wivrn being used
```json
{"runtime":["/nix/store/9kn7ql1snn5nbvqij876y98k6gpphlv1-opencomposite-578a1a5c57204e7db31299351c8e312ead9ba7c4"],"version":1}
```

and then once wivrn is shut down, the vrpath returns to that first variant

From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwvucontrol 0.3.1 -> 0.4.1
Date: Thu, 30 May 2024 08:15:13 +0000
Message-ID: <315809.r2087574162@nixpkgs.nixlore.dev>
In-Reply-To: <315809@nixpkgs.nixlore.dev>
References: <315809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315809#pullrequestreview-2087574162
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It successfully builds, but I see this in build log:
```log
pwvucontrol> Program desktop-file-validate found: YES (/nix/store/rmk31w7i6ijps82v2zdy6jp2hpqz65x4-desktop-file-utils-0.27/bin/desktop-file-validate)
pwvucontrol> Program appstream-util found: NO
```

So perhaps [add](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20appstream-util&type=code) `appstream-glib` to native build inputs for appstream-util?

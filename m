From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: Fix libwacom-show-stylus
Date: Sat, 25 Jan 2025 11:39:12 +0000
Message-ID: <372392.c2613937301@nixpkgs.nixlore.dev>
In-Reply-To: <372392@nixpkgs.nixlore.dev>
References: <372392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372392#issuecomment-2613937301
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late review, this quadruples the closure size:

```ShellSession
$ nix path-info -Sh /nix/store/byfagq3sdqw9qqg40va2fm4pnyzk7pj7-libwacom-2.14.0 /nix/store/ip3c6ic7pzhs2ja9540abl8l183slfbb-libwacom-2.14.0
/nix/store/byfagq3sdqw9qqg40va2fm4pnyzk7pj7-libwacom-2.14.0	  54.3 MiB
/nix/store/ip3c6ic7pzhs2ja9540abl8l183slfbb-libwacom-2.14.0	 192.7 MiB
```

Would it be possible to split the binaries into separate output?

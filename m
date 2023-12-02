From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: 1.12.0 -> 1.13.1
Date: Sat, 02 Dec 2023 12:28:20 +0000
Message-ID: <270136.c1837137146@nixpkgs.nixlore.dev>
In-Reply-To: <270136@nixpkgs.nixlore.dev>
References: <270136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270136#issuecomment-1837137146
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could someone elaborate why the build is failing.
The logs only say - 
```
nix-env did not evaluate cleanly:
 ["trace: warning: `vendorSha256` is deprecated. Use `vendorHash` instead", "trace: warning: `vendorSha256` is deprecated. Use `vendorHash` instead", "trace: warning: `vendorSha256` is deprecated. Use `vendorHash` instead", "trace: warning: `vendorSha256` is deprecated. Use `vendorHash` instead", "trace: warning: `vendorSha256` is deprecated. Use `vendorHash` instead"]
```

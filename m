From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol.*: 1.4.5 -> 2.1.0
Date: Sat, 05 Apr 2025 12:02:54 +0000
Message-ID: <394379.rc2029852639@nixpkgs.nixlore.dev>
In-Reply-To: <394379.rc2019966055@nixpkgs.nixlore.dev>
References: <394379@nixpkgs.nixlore.dev> <394379.rc2019966055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394379#discussion_r2029852639
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrold.nix b/pkgs/applications/system/coolercontrol/coolercontrold.nix

We've had some difficulty with nvidia testers as well, and currently nvml doesn't work anyway. (fallback cli tools are used) 
We can look at this again later if need be.

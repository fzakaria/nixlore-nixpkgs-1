From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Thu, 09 Jan 2025 22:22:40 +0000
Message-ID: <372216.c2581355290@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2581355290
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to recreate the error on my machine. I added programs.virt-manager.enable to my config, which created /etc/dconf/profile/user containing the same file-db line that was causing the error. 
```
user-db:user
file-db:/nix/store/h2ry75cvpm3alp485lcis72j58vrw8wb-dconf-db
```

Strangely, I'm still able to run steam with no problem.

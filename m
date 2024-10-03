From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discuss how many versions of Kernel flavors to keep
Date: Thu, 03 Oct 2024 14:07:46 +0000
Message-ID: <346018.c2391519536@nixpkgs.nixlore.dev>
In-Reply-To: <346018@nixpkgs.nixlore.dev>
References: <346018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346018#issuecomment-2391519536
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory it would be sufficient to just remove the stuff from `linux-kernels`, but it's kinda ugly to have an update-script generating commits for packages that don't exist.

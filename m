From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 3.5.9 -> 3.6.6
Date: Sun, 22 Dec 2024 14:50:44 +0000
Message-ID: <367347.c2558481455@nixpkgs.nixlore.dev>
In-Reply-To: <367347@nixpkgs.nixlore.dev>
References: <367347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367347#issuecomment-2558481455
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried making the PR as skimmable and easy-to-process as possible. 

You failed :)
![image](https://github.com/user-attachments/assets/f2f525dd-f200-4f3c-91e8-f3b90a0de5d0)

You made the nix expression invalid.

Check the CI pipeline, after proposing the change, if it fails fix it!

If your confident, that your changes are ready to be merged contact the maintainers of the package (here: justanotherariel, see meta section of the file you edited...)

And again: Do not create a new pr for each version bump because a new patch has been released, simply update your pr.

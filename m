From: "ezrizhu" <ezrizhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Sat, 07 Jun 2025 05:45:51 +0000
Message-ID: <414649.c2951885617@nixpkgs.nixlore.dev>
In-Reply-To: <414649@nixpkgs.nixlore.dev>
References: <414649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414649#issuecomment-2951885617
X-GitHub-Login: ezrizhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it is using any part of tmpfs here [edit: it is] and it could be the memory running out of space [edit: i think so], could you run `free -h`, as well as a `df -h` to cover the grounds. 
[edit: also run `mount`]

From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: don't include /var
Date: Wed, 16 Oct 2024 11:47:43 +0000
Message-ID: <348973.c2416582887@nixpkgs.nixlore.dev>
In-Reply-To: <348973@nixpkgs.nixlore.dev>
References: <348973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348973#issuecomment-2416582887
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't `/var` be bind-mounted by the init script?

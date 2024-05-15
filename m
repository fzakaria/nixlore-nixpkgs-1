From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Wed, 15 May 2024 07:50:35 +0000
Message-ID: <302059.c2111817438@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2111817438
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The kernel param initcall_blacklist=simpledrm_platform_driver_init is the only thing that solved it for me.

@Carlosjrlu can you please confirm that when setting this param no TTYs are visible (accessible through strg+alt+number) and that no kernel log is visible on boot?

From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fex: add thunk libs
Date: Sat, 31 May 2025 08:08:32 +0000
Message-ID: <376850.c2924649208@nixpkgs.nixlore.dev>
In-Reply-To: <376850@nixpkgs.nixlore.dev>
References: <376850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376850#issuecomment-2924649208
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tagging @andre4ik3 in case this is interesting to them. Library forwarding (misleadingly often called "thunks") improves performance in Vulkan and OpenGL applications, enables support for non-Mesa GPU drivers, and is required for compatibility with some specific applications. So it's definitely a useful feature to have upstream support for :)

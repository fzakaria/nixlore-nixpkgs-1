From: "jasonkwh" <jasonkwh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Microphone not working on NixOS 24.11
Date: Tue, 17 Dec 2024 22:23:30 +0000
Message-ID: <365577.c2549770634@nixpkgs.nixlore.dev>
In-Reply-To: <365577@nixpkgs.nixlore.dev>
References: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577#issuecomment-2549770634
X-GitHub-Login: jasonkwh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I can confirmed something was changed after 6.6.63 kernel. I did a manual rebuilt of the 6.6.63 kernel and the microphone starts working again. But if I use 6.6.64, 6.6.66 or 6.12.3 kernel, microphone is not detected again

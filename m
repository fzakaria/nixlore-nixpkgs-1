From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-pam: remove BerkeleyDB dependency
Date: Mon, 14 Apr 2025 20:10:39 +0000
Message-ID: <397693.c2802872116@nixpkgs.nixlore.dev>
In-Reply-To: <397693@nixpkgs.nixlore.dev>
References: <397693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397693#issuecomment-2802872116
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we just needed openssh client. The usage of gdbm (GPL) is flipping the license of linux-pam from BSD to GPL. we solved the issue to have an openssh derivation with linux-pam disabled, as it is just used for server installations

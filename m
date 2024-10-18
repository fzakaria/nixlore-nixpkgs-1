From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpu-screen-recorder: fails to record
Date: Fri, 18 Oct 2024 22:52:31 +0000
Message-ID: <349648.c2423341825@nixpkgs.nixlore.dev>
In-Reply-To: <349648@nixpkgs.nixlore.dev>
References: <349648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349648#issuecomment-2423341825
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh ok nice, that could be used. I fixed it also in the gpu-screen-recorder source code, to make it fallback to PATH if not found in the same directory (released version 4.2.3 with the change).

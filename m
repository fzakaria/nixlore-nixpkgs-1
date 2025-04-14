From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: libglvnd vs libGL vs libGLX vs libGLU vs mesa
Date: Mon, 14 Apr 2025 06:48:36 +0000
Message-ID: <398473.c2800638905@nixpkgs.nixlore.dev>
In-Reply-To: <398473@nixpkgs.nixlore.dev>
References: <398473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398473#issuecomment-2800638905
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short version: libGL, libGLX and libGLU are all separate libraries, so you need to know which one your application requires and provide it that. Don't use libglvnd directly, libGL* are aliases for it where appropriate. Don't use Mesa ever, unless you know exactly what you're doing.

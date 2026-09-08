From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: libglvnd vs libGL vs libGLX vs libGLU vs mesa
Date: Tue, 08 Sep 2026 07:57:54 +0000
Message-ID: <398473.c5581409998@nixpkgs.nixlore.dev>
In-Reply-To: <398473@nixpkgs.nixlore.dev>
References: <398473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398473#issuecomment-5581409998
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once again, these are all different libraries entirely. They are not interchangeable and never were, except libglvnd, which you should basically never use directly.

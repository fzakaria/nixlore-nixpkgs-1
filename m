From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Thu, 10 Jul 2025 05:52:34 +0000
Message-ID: <417613.c3055687664@nixpkgs.nixlore.dev>
In-Reply-To: <417613@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#issuecomment-3055687664
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not the problem, the problem is that it's trying to explicitly specify a hardware render device when we're trying to force it to software. I don't think Weston will help here.

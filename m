From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi-unwrapped: 0.4.2 -> 25.2.7
Date: Fri, 07 Feb 2025 13:18:13 +0000
Message-ID: <380069.c2642887326@nixpkgs.nixlore.dev>
In-Reply-To: <380069@nixpkgs.nixlore.dev>
References: <380069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380069#issuecomment-2642887326
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This shouldn't have been so rushed. init.lua will work, but with a warning. We should update the implementation to not use a deprecated feature.

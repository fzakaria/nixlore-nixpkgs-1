From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed editor ldconfig issue
Date: Thu, 24 Oct 2024 06:59:38 +0000
Message-ID: <350810.c2434456750@nixpkgs.nixlore.dev>
In-Reply-To: <350810@nixpkgs.nixlore.dev>
References: <350810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350810#issuecomment-2434456750
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using an FHS, you don't need to add the language servers yourself. Zed should be able to download its own language servers and run them.
Is there anything missing from our provided FHS wrapper for the language servers you need?

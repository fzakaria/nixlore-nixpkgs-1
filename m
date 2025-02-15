From: "Thao-Tran" <Thao-Tran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ember-language-server: init at 2.30.5
Date: Sat, 15 Feb 2025 18:52:47 +0000
Message-ID: <382209.c2661044960@nixpkgs.nixlore.dev>
In-Reply-To: <382209@nixpkgs.nixlore.dev>
References: <382209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382209#issuecomment-2661044960
X-GitHub-Login: Thao-Tran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tert0 Just a small question about this suggested change:
> ```diff
> -    repo = pname;
> +    repo = "ember-language-server";
> ```
Is there a reason why repeating the package name is preferred over using the variable?

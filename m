From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailwindcss-language-server: 0.14.23 -> 0.14.24, use LTS versions of nodejs
Date: Tue, 08 Jul 2025 15:22:35 +0000
Message-ID: <422322.c3049389118@nixpkgs.nixlore.dev>
In-Reply-To: <422322@nixpkgs.nixlore.dev>
References: <422322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422322#issuecomment-3049389118
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I make my tailwindcss-language server to use `nodejs_22`?

You may want to override the inputs

pkgs.tailwindcss-language-server.override {
  nodejs = pkgs.nodejs_22;
}

And, I am run into the same issue (this is also why i notice this). IIRC, I can build this PR, I guess nodejs was already point to 22?

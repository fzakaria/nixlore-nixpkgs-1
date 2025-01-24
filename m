From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: az ml (azure-cli-extension ml)
Date: Fri, 24 Jan 2025 20:57:16 +0000
Message-ID: <376459.c2613366783@nixpkgs.nixlore.dev>
In-Reply-To: <376459@nixpkgs.nixlore.dev>
References: <376459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376459#issuecomment-2613366783
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, currently that's not supported. The output of the tool shows where the index file is stored. Open that with jless, wich is a great tool for working with large json files. Search for your extension and translate that into a nix expression. There is a README in the azure-cli dir describing the requirements, but it is outdated.

Let me know of you need any help (you can also ping me on matrix, link is on my profile).

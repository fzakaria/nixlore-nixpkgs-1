From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions-update: init
Date: Fri, 14 Mar 2025 05:43:04 +0000
Message-ID: <389585.r2684331201@nixpkgs.nixlore.dev>
In-Reply-To: <389585@nixpkgs.nixlore.dev>
References: <389585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389585#pullrequestreview-2684331201
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I left a few minor comments.

I have more important questions now:

1. I see you're doing a lot of processing to manually update the hash with the updated one. There are tools that do that already. Wouldn't it be better to use those tools instead of reinventing them?
2. How do you handle extensions that have multiple hashes based on their system ? I have the feeling that this is not covered by the script.
3. How is the script meant to be used? I don't really understand how to run it.

Thanks!

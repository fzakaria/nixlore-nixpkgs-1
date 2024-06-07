From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-filemanager-app: init at 1.0.4
Date: Fri, 07 Jun 2024 09:20:18 +0000
Message-ID: <316240.r2104065709@nixpkgs.nixlore.dev>
In-Reply-To: <316240@nixpkgs.nixlore.dev>
References: <316240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316240#pullrequestreview-2104065709
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Almost good for me, 2 small things:

1. Use `runTest`
2. Pass the new files you're introducing through `nixfmt-rfc-style`

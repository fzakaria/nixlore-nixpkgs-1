From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libreoffice-still: 24.8.4.2 -> 24.8.5.2
Date: Tue, 18 Mar 2025 13:27:09 +0000
Message-ID: <390808.c2733224556@nixpkgs.nixlore.dev>
In-Reply-To: <390808@nixpkgs.nixlore.dev>
References: <390808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390808#issuecomment-2733224556
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 6 hours is a hard limit of GitHub-hosted runners https://docs.github.com/en/actions/administering-github-actions/usage-limits-billing-and-administration#usage-limits

Looks like the single `libreoffice` package takes more than 6 hours to build, I don't think we can do anything in this case.

If multiple packages in a single build takes more than 6 hours, we can split the packages, and use github actions cache to save and restore.

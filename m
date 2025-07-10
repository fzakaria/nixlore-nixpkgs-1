From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {rundeck, rundeck-cli}: switch to jre
Date: Thu, 10 Jul 2025 13:19:28 +0000
Message-ID: <424017.c3057432775@nixpkgs.nixlore.dev>
In-Reply-To: <424017@nixpkgs.nixlore.dev>
References: <424017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424017#issuecomment-3057432775
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>More secure approach.

More secure?

What are the technical reasons for switching to `temurin-bin` (a binary distribution), given that `openjdk`, which is built from source, works well? IMO, we should avoid relying on binary distributions whenever possible... I've seen where that leads all the time.

Also, is it possible that the Temurin edition includes additional modules we don't actually need in `rundeck` and `rundeck-cli` ?

Could you please clarify the motivation behind this change?

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Sat, 15 Jun 2024 10:51:51 +0000
Message-ID: <317959.c2169300473@nixpkgs.nixlore.dev>
In-Reply-To: <317959@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#issuecomment-2169300473
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition, you should not modify the document and perform treewide changes in one commit. This makes the situation even more unclear to reviewers: although you gave the command, since I found some changes that were obviously not completed by this command, So how do I ensure that all the modifications in your commit (which contains thousands of files and can even freeze Firefox when browsing online) are reliable?

The modification of the document is also incomplete. You have not modified the corresponding part in the nixpkgs manual, which creates more confusion. The manual still describes it as "right": https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#description-var-meta-description

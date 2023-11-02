From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq, search index error
Date: Thu, 02 Nov 2023 16:55:21 +0000
Message-ID: <264885.c1791114945@nixpkgs.nixlore.dev>
In-Reply-To: <264885@nixpkgs.nixlore.dev>
References: <264885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264885#issuecomment-1791114945
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with logseq is caused by the electron version not matching upstream after #264884. This causes the search index error.

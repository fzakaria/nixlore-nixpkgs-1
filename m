From: "hyperparabolic" <hyperparabolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet - use lib.mkDefault for GTK theme options
Date: Tue, 03 Sep 2024 14:33:19 +0000
Message-ID: <335889.c2326688023@nixpkgs.nixlore.dev>
In-Reply-To: <335889@nixpkgs.nixlore.dev>
References: <335889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335889#issuecomment-2326688023
X-GitHub-Login: hyperparabolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite what I was asking. Creating any default seems to preempt the ability to inherit the default from the package. That also can be behavior somebody else is relying on.

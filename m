From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nebula: add reload support to module
Date: Tue, 08 Apr 2025 00:54:49 +0000
Message-ID: <396898.c2784965827@nixpkgs.nixlore.dev>
In-Reply-To: <396898@nixpkgs.nixlore.dev>
References: <396898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396898#issuecomment-2784965827
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, yeah, that should not work then. My testing was based on an overriden cfg file. Thank you for the review. 

To make this work an indirection would have to be configured, I will redo this PR and add a symlinken then.

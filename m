From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: make deriv options overridable attributes
Date: Thu, 06 Jun 2024 21:09:49 +0000
Message-ID: <317746.c2153413632@nixpkgs.nixlore.dev>
In-Reply-To: <317746@nixpkgs.nixlore.dev>
References: <317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317746#issuecomment-2153413632
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm - I would put the options in passthru - this is how the Emacs package does it for checking "withNativeCompilation".

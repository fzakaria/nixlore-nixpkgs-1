From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: guard assertion messages against eval failures
Date: Wed, 19 Jun 2024 18:19:36 +0000
Message-ID: <320846.c2179275259@nixpkgs.nixlore.dev>
In-Reply-To: <320846@nixpkgs.nixlore.dev>
References: <320846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320846#issuecomment-2179275259
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I really dislike this method of repeating the condition in the message to replace the message with a more nonsense one. I think it would have been better for this to have simply altered the behavior of the `assertions` option, maybe with an `apply` setting for the type of `message`, so that it replaces the message with `"assertion not triggered"` or something.

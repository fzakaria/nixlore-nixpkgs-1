From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: init at 4.0.2
Date: Mon, 22 Jul 2024 13:25:52 +0000
Message-ID: <328205.c2242958564@nixpkgs.nixlore.dev>
In-Reply-To: <328205@nixpkgs.nixlore.dev>
References: <328205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328205#issuecomment-2242958564
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made the changes, and pushed a new version.

Experimented a lot of things to see if we could serve it using something else than PHP's built-in server, but it seam overly complicated compared to the scope of the project.
As the Dockerfile of the IFM github repository uses php's builtin server, the app is probably built around single-threading anyway.

So I reverted back to using it, and added a disclaimer in the `enable` description in order to prevent anyone from using it in a heavy prod context.
@gator tell me if that's satisfactory for you :slightly_smiling_face:

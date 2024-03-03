From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update mautrix-telegram service, add user, copy config to writable folder
Date: Sun, 03 Mar 2024 07:12:49 +0000
Message-ID: <292780.c1975069821@nixpkgs.nixlore.dev>
In-Reply-To: <292780@nixpkgs.nixlore.dev>
References: <292780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292780#issuecomment-1975069821
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the clarification on environment file. I also figured out that mautrix-whatsapp, is based on mautrix go, whereas mautrix-telegram is based on mautrix python. Only mautrix python supports overriding with environment variables like this. So for mautrix-whatsapp there needs to be a workardound, for mautrix-telegram not. So the solution I introduced indeed  doesn't make much sense here.

I will open another PR today only with the last two changes as you suggested.

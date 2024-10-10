From: "dkowis" <dkowis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak upgrade needs a "build" before it'll work
Date: Thu, 10 Oct 2024 15:11:06 +0000
Message-ID: <347658.c2405398323@nixpkgs.nixlore.dev>
In-Reply-To: <347658@nixpkgs.nixlore.dev>
References: <347658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347658#issuecomment-2405398323
X-GitHub-Login: dkowis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe get it to 26, since that's supposed to be supported longer, as per their [blog](https://www.keycloak.org/2024/10/release-updates) I know that's way more than a backport, but it gets us to "their stable" and should be less disruptive.

From: "AndreasBVB" <AndreasBVB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant: Setup failed for dependencies: ['map']
Date: Thu, 26 Sep 2024 15:34:50 +0000
Message-ID: <342726.c2377310300@nixpkgs.nixlore.dev>
In-Reply-To: <342726@nixpkgs.nixlore.dev>
References: <342726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342726#issuecomment-2377310300
X-GitHub-Login: AndreasBVB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed this by deleting the existing Map dashboard and restart HomeAssistant.

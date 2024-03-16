From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pretix: init at 2024.2.0
Date: Sat, 16 Mar 2024 14:13:27 +0000
Message-ID: <296180.c2001999321@nixpkgs.nixlore.dev>
In-Reply-To: <296180@nixpkgs.nixlore.dev>
References: <296180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296180#issuecomment-2001999321
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deployed and tested with a custom event. Ordered a ticket, received mail, got a PDF ticket, could download a passbook. The packaged plugins work. Pretix without plugins will be cached, but changing them will force a rebuild, since they are propagated into the package, so that their static files can be collected by Django app.

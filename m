From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: restart mailman service on failure
Date: Mon, 30 Oct 2023 08:11:06 +0000
Message-ID: <261770.c1784677672@nixpkgs.nixlore.dev>
In-Reply-To: <261770@nixpkgs.nixlore.dev>
References: <261770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261770#issuecomment-1784677672
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we restart the other services (e.g. mailman-uwsgi) on failure as well?

From: "johannwagner" <johannwagner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Librenms sql socket
Date: Thu, 18 Jul 2024 06:48:05 +0000
Message-ID: <315390.c2235752627@nixpkgs.nixlore.dev>
In-Reply-To: <315390@nixpkgs.nixlore.dev>
References: <315390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315390#issuecomment-2235752627
X-GitHub-Login: johannwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are racey, not sure how to deal with those in terms of this PR. snmpd stops on the 2nd machine and then the test hangs. This is probably not related to this PR.

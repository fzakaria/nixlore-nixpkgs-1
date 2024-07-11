From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: 1.3.11 -> 1.4.0
Date: Thu, 11 Jul 2024 17:40:13 +0000
Message-ID: <326347.r2172572299@nixpkgs.nixlore.dev>
In-Reply-To: <326347@nixpkgs.nixlore.dev>
References: <326347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326347#pullrequestreview-2172572299
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, tested this with my Raise :+1:

 - I have confirmed that the udev rules haven't changed since they were last updated
 - The udev rule workaround has been correctly updated :+1:

We *could* also try to patch out the new prompt which offers auto-updates; but given that it is a one time thing (after declining), this doesn't seem too important.

Reviewed-by: amesgen <amesgen@users.noreply.github.com>

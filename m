From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibm-sw-tpm2: add Darwin support
Date: Sat, 09 Dec 2023 08:44:42 +0000
Message-ID: <273080.r1773622619@nixpkgs.nixlore.dev>
In-Reply-To: <273080@nixpkgs.nixlore.dev>
References: <273080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273080#pullrequestreview-1773622619
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to build fine. Waiting for eval to complete because I can't remember if this needs to go to staging or not (I think it might be a checkInputs of tpm2-tss which is a dep of systemd...)

Reviewed-by: delroth <delroth@users.noreply.github.com>

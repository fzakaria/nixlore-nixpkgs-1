From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gscan2pdf`: can not open Edit->Preferences
Date: Sun, 03 Mar 2024 15:01:43 +0000
Message-ID: <292991.c1975190043@nixpkgs.nixlore.dev>
In-Reply-To: <292991@nixpkgs.nixlore.dev>
References: <292991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292991#issuecomment-1975190043
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Jens Getreu (2024-03-03 14:46:03)
> Does the dialogue connect to some service that must be running?

The whole app might be trying to connect to SANE when it starts,
but I don't think anything is needed for that particular dialogue.

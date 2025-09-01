From: "Noah765" <Noah765@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rinf_cli: init at 8.8.1
Date: Mon, 01 Sep 2025 19:28:35 +0000
Message-ID: <413223.c3243142081@nixpkgs.nixlore.dev>
In-Reply-To: <413223@nixpkgs.nixlore.dev>
References: <413223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413223#issuecomment-3243142081
X-GitHub-Login: Noah765
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Noah765 hi, is it possible to add older versions too? for example Flutter 3.24 supports only rinf@7.3.1 and etc. Maybe rinf_cli-7 would be good version to support. Thanks in advance!

I don't think that it is  worth maintaining multiple versions of CLI tools like this one just for compatibility, as that would overcrowd nixpkgs with endless amounts of legacy package versions.

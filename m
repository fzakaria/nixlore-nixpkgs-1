From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Thu, 23 Jan 2025 03:21:57 +0000
Message-ID: <373931.c2608765155@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2608765155
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's actually possible to stop the services, just addresses service needs to be stopped first. 
UPD. it breaks the tests

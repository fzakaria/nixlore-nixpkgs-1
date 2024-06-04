From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.6.4
Date: Tue, 04 Jun 2024 10:29:51 +0000
Message-ID: <316647.c2147184529@nixpkgs.nixlore.dev>
In-Reply-To: <316647@nixpkgs.nixlore.dev>
References: <316647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316647#issuecomment-2147184529
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for the extensive review comments, @AndersonTorres, @doronbehar!

By the way, that (https://github.com/NixOS/nixpkgs/pull/316647#issuecomment-2146587576) failure sounds very weird. Seems like a concurrency problem in the tests? Well, but if the CI reported no issue, it means that everybody is going to get a correct package.

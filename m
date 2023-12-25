From: "Hakky54" <Hakky54@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: init at 2.2.0
Date: Mon, 25 Dec 2023 13:08:08 +0000
Message-ID: <276299.c1868978423@nixpkgs.nixlore.dev>
In-Reply-To: <276299@nixpkgs.nixlore.dev>
References: <276299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276299#issuecomment-1868978423
X-GitHub-Login: Hakky54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is indeed creating files and directories, which shouldn't be an issue when running in directories where no additional permission is needed such as home directory. However looking at the logs it seems like at that place sudo is needed

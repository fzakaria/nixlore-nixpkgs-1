From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seclists: add archiveExtract option
Date: Mon, 19 Aug 2024 09:04:10 +0000
Message-ID: <329917.c2296052910@nixpkgs.nixlore.dev>
In-Reply-To: <329917@nixpkgs.nixlore.dev>
References: <329917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329917#issuecomment-2296052910
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated in another comment, I am not quite sure "boolean extraction" is the best we can do:

> 2. If it allowed to extract other files, the fact that it is a boolean gives you "all or nothing", which might explode the size of the package when installed.
>
> A potential solution could be to pass a list of relative archives path to extract, which would be empty by default.
It would add extraction steps to the install script for each given path.

Has this solution been explored at all? Is there a problem with it?

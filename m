From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vuetorrent: init at 2.18.0
Date: Mon, 02 Dec 2024 04:13:51 +0000
Message-ID: <358030.c2510540619@nixpkgs.nixlore.dev>
In-Reply-To: <358030@nixpkgs.nixlore.dev>
References: <358030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358030#issuecomment-2510540619
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comments have been implemented, only one question:

Since the initial PR was download a zip file and packaging the contents, I had the platforms set to `platforms.all`, but now that it's using `buildNpmPackage`, I'm not sure what platform to put.

Should I leave it as `all`? Or is there a subset that `buildNpmPackage` works with?

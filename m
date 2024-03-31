From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portablemc: init at 4.3.0
Date: Sun, 31 Mar 2024 11:51:53 +0000
Message-ID: <295652.c2028672300@nixpkgs.nixlore.dev>
In-Reply-To: <295652@nixpkgs.nixlore.dev>
References: <295652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295652#issuecomment-2028672300
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a little reformatting, moved over to explicitly using `dependencies` and `build-system`, used `python3Packages` instead of `python3.pkgs`.

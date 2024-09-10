From: "omad" <omad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.22 -> 0.6.23
Date: Tue, 10 Sep 2024 02:54:50 +0000
Message-ID: <334204.c2339508108@nixpkgs.nixlore.dev>
In-Reply-To: <334204@nixpkgs.nixlore.dev>
References: <334204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334204#issuecomment-2339508108
X-GitHub-Login: omad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version adds a new dependency on the Python package `flask-httpauth`. It needs to be added to the `propagatedBuildInputs`.

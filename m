From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rquickshare: build from source
Date: Tue, 07 Jan 2025 17:48:06 +0000
Message-ID: <368138.c2575894776@nixpkgs.nixlore.dev>
In-Reply-To: <368138@nixpkgs.nixlore.dev>
References: <368138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368138#issuecomment-2575894776
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Splitting the build would mean just a duplication of code and doubling maintenance required (every change that is done for the main version, would be need to be done for the legacy one). 

The idea is exactly avoid this, because if there is a change that only affects one version you would need to only change that version.

But anyway, fine. I am against of merging in this state but another committer can do so.

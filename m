From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlg: init at 1.8.5
Date: Sun, 17 Mar 2024 02:50:41 +0000
Message-ID: <296530.c2002287184@nixpkgs.nixlore.dev>
In-Reply-To: <296530@nixpkgs.nixlore.dev>
References: <296530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296530#issuecomment-2002287184
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why `prev.fetchPypi` doesn't work, but `final.fetchPypi`does. 
I should have tested building it locally before pushing it.

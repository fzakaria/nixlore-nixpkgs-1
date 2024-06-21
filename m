From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Fri, 21 Jun 2024 16:48:02 +0000
Message-ID: <318777.c2183096825@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-2183096825
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not make at least an addtional option to the postgresql package. I had this error as well and I totally would like my database to automatically REINDEX ...  instead of breaking. It took me some time to fix this for something that shoudn't break on an update, thus making the system not reproducible anymore...

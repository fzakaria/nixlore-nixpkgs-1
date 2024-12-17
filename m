From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Tue, 17 Dec 2024 11:54:30 +0000
Message-ID: <359126.c2548258592@nixpkgs.nixlore.dev>
In-Reply-To: <359126@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#issuecomment-2548258592
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm slightly confused by the whole ABI discussion. AFAICT, all the bindiff binary does to the UI jar is to launch it via Java, and that's it — the UI jar then calls bindiff the CLI tool in order to get its functionality. An approach where the UI jar is fetched from the binary release should be doable here

To demonstrate my point: this is bindiff built with my PR, using the prebuilt JAR file from the open-source release:
![image](https://github.com/user-attachments/assets/021f7da1-7696-4170-beea-6571c330124a)

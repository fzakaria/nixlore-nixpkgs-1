From: "joygnu" <joygnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noriskclient-launcher: init at 0.5.16
Date: Mon, 11 Nov 2024 17:42:58 +0000
Message-ID: <350966.c2468716705@nixpkgs.nixlore.dev>
In-Reply-To: <350966@nixpkgs.nixlore.dev>
References: <350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350966#issuecomment-2468716705
X-GitHub-Login: joygnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am a beta tester, and when I try to launch the client, I encounter the following error:

```plaintext
[11-11-2024 18:31:56] | DEBUG | lsb_release command failed with Os { code: 2, kind: NotFound, message: "No such file or directory" }
...
[11-11-2024 18:31:56] | DEBUG | Process exited with code: 127
[11-11-2024 18:31:56] | ERROR | Failed to launch client: Process exited with non-zero code: 127
```

Here is a link to the complete log: [Full Log](https://kappa.lol/WeDQE)

From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcov: init at 1.16
Date: Sun, 04 May 2025 10:46:30 +0000
Message-ID: <393729.c2849139527@nixpkgs.nixlore.dev>
In-Reply-To: <393729@nixpkgs.nixlore.dev>
References: <393729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393729#issuecomment-2849139527
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221 Thanks for the reply, I understand better what is happening now

Running `fastcov` within `.build/test` generate the `covage.json` properly:
```
$ fastcov --lcov -o report.info
[0.005s] [info]: Found 62 coverage files (.gcda)
[0.012s] [info]: Spawned 13 gcov processes, each processing at most 5 coverage files
[0.003s] [info]: Processed 62 .gcov files (62 total, 0 skipped)
[0.006s] [info]: Spawned 13 exclusion marker scanning processes, each processing at most 5 source files
[0.002s] [info]: Scanned 62 source files for exclusion markers
[0.002s] [info]: Created lcov info file 'report.info'
```

And I was able to generate a web report following the README:

![image](https://github.com/user-attachments/assets/c01f0df9-aad1-48ef-8c5c-64f0d88faee8)

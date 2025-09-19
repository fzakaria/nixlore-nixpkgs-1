From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.1.14
Date: Fri, 19 Sep 2025 20:15:41 +0000
Message-ID: <420035.c3313690043@nixpkgs.nixlore.dev>
In-Reply-To: <420035@nixpkgs.nixlore.dev>
References: <420035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420035#issuecomment-3313690043
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm especially confused how the workload step is replaced and how it works without the wasi-sdk?

@XBagon The wasi-sdk/wasm workload is only needed for building Extensions (the editor doent come with any right now), and building the Extension Browser, which is not ready for use yet

The main desktop editor app does not rely on WASM

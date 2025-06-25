From: "Lewenhaupt" <Lewenhaupt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli: init at 0.1.3
Date: Wed, 25 Jun 2025 22:24:31 +0000
Message-ID: <420047.c3006412305@nixpkgs.nixlore.dev>
In-Reply-To: <420047@nixpkgs.nixlore.dev>
References: <420047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420047#issuecomment-3006412305
X-GitHub-Login: Lewenhaupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I faced the same issue as you did when I didn't download the `package-lock.json` but instead tried to generate it myself. Not sure why that broke though. I also noticed something strange, if I run it via npx, the version is 0.1.1 and that seems to be the version of main in the repo as well. But for some reason I also got 0.1.3 at one point. Unfortunately they don't seem to have any tags yet.

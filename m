From: "42willow" <42willow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: fix qt version incompatibility
Date: Tue, 14 Jan 2025 20:45:16 +0000
Message-ID: <372918.c2591068410@nixpkgs.nixlore.dev>
In-Reply-To: <372918@nixpkgs.nixlore.dev>
References: <372918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372918#issuecomment-2591068410
X-GitHub-Login: 42willow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > unfortunately I am still getting the same error: `Cannot mix incompatible Qt library (5.15.15) with this library (5.15.17)`
> 
> Can you try?
> 
> ```
> export QT_PLUGIN_PATH=""
> export QML2_IMPORT_PATH=""
> ```

That worked! Thanks so much for your work

passing those env variables also seems to fix the issue I had with running the package currently in nixpkgs😅- I haven’t tested the functionality of the program yet though but should have time to in 24 hours

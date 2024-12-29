From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.3.1
Date: Sun, 29 Dec 2024 15:03:53 +0000
Message-ID: <282848.c2564751810@nixpkgs.nixlore.dev>
In-Reply-To: <282848@nixpkgs.nixlore.dev>
References: <282848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282848#issuecomment-2564751810
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build for platforms other than x64 Linux fails due to #365375.
```
      > Could not find tesseract-5.3.1-1.5.9-linux-arm64.jar (org.bytedeco:tesseract:5.3.1-1.5.9).
        Searched in the following locations:
            https://repo.maven.apache.org/maven2/org/bytedeco/tesseract/5.3.1-1.5.9/tesseract-5.3.1-1.5.9-linux-arm64.jar
      > Could not find leptonica-1.83.0-1.5.9-linux-arm64.jar (org.bytedeco:leptonica:1.83.0-1.5.9).
        Searched in the following locations:
            https://repo.maven.apache.org/maven2/org/bytedeco/leptonica/1.83.0-1.5.9/leptonica-1.83.0-1.5.9-linux-arm64.jar
```
Please mark as broken or fix the fetch invocation (I am not sure how to do that here..)

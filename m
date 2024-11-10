From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Android Studio with nixpkgs-provided SDK does not work
Date: Sun, 10 Nov 2024 21:41:27 +0000
Message-ID: <355045.c2466938460@nixpkgs.nixlore.dev>
In-Reply-To: <355045@nixpkgs.nixlore.dev>
References: <355045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355045#issuecomment-2466938460
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for the help, the ritual worked for me!

I'm not working on an Android Studio project (I'm using Expo), so I downloaded a sample project from https://github.com/android/storage-samples/tree/main/ActionOpenDocument and opened it on Android Studio just like in your video. 

I clicked on `File` (top left hamburger icon) -> `Close Project` to go back to the main menu. Then, on the top right kebab menu I finally have access to the `Virtual Device Manager` and I can now set up a device for Expo to use!

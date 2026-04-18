From: "Dialga" <Dialga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeFileSync: BUG: "Access blocked: Authorization Error"
Date: Sat, 18 Apr 2026 13:24:06 +0000
Message-ID: <385576.c4273751079@nixpkgs.nixlore.dev>
In-Reply-To: <385576@nixpkgs.nixlore.dev>
References: <385576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385576#issuecomment-4273751079
X-GitHub-Login: Dialga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to create your own google cloud project, see https://apps.make.com/google-drive#create-and-configure-a-google-cloud-platform-proje.
Then put the client_id and client_secret values in the getGdriveClientId() and getGdriveClientSecret() functions on lines 88-89 of FreeFileSync/Source/afs/gdrive.cpp.

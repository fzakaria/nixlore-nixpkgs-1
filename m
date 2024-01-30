From: "ImBearChild" <ImBearChild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt: Newly introduced QML import mechanism breaks KDE application
Date: Tue, 30 Jan 2024 08:11:25 +0000
Message-ID: <284912.c1916284022@nixpkgs.nixlore.dev>
In-Reply-To: <284912@nixpkgs.nixlore.dev>
References: <284912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284912#issuecomment-1916284022
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested, I've attached the relevant logs for analysis:

 [log1.log](https://github.com/NixOS/nixpkgs/files/14094551/log.log) ,captured with `QT_LOGGING_RULES="qt.qml.import=true" QML_IMPORT_TRACE=true`

[log2.log](https://github.com/NixOS/nixpkgs/files/14094582/log.log), captured with `QT_LOGGING_RULES="qt.qml.import=true" QML_IMPORT_TRACE=true QML2_IMPORT_PATH=$NIXPKGS_QT5_QML_IMPORT_PATH`

The initial attempt with `QT_LOGGING_RULES=qt.qml.import=true` didn't produce desired logging output. Therefore, I ran it again with the additional `QML_IMPORT_TRACE=true` setting.

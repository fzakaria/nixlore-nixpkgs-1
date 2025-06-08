From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathpix-snipping-tool: Qt error
Date: Sun, 08 Jun 2025 16:29:01 +0000
Message-ID: <414692.c2954163858@nixpkgs.nixlore.dev>
In-Reply-To: <414692@nixpkgs.nixlore.dev>
References: <414692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414692#issuecomment-2954163858
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~]$ QT_DEBUG_PLUGINS=1 mathpix-snipping-tool 
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqconnmanbearer.so"
Found metadata in lib /nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqconnmanbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "connman"
        ]
    },
    "archreq": 0,
    "className": "QConnmanEnginePlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("connman")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqgenericbearer.so"
Found metadata in lib /nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqgenericbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "generic"
        ]
    },
    "archreq": 0,
    "className": "QGenericEnginePlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("generic")
QFactoryLoader::QFactoryLoader() looking at "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqnmbearer.so"
Found metadata in lib /nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqnmbearer.so, metadata=
{
    "IID": "org.qt-project.Qt.QBearerEngineFactoryInterface",
    "MetaData": {
        "Keys": [
            "networkmanager"
        ]
    },
    "archreq": 0,
    "className": "QNetworkManagerEnginePlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("networkmanager")
loaded library "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqconnmanbearer.so"
loaded library "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqgenericbearer.so"
loaded library "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/bearer/libqnmbearer.so"
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/platforms" ...
QFactoryLoader::QFactoryLoader() looking at "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/platforms/libqxcb.so"
Found metadata in lib /nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/platforms/libqxcb.so, metadata=
{
    "IID": "org.qt-project.Qt.QPA.QPlatformIntegrationFactoryInterface.5.3",
    "MetaData": {
        "Keys": [
            "xcb"
        ]
    },
    "archreq": 0,
    "className": "QXcbIntegrationPlugin",
    "debug": false,
    "version": 331520
}


Got keys from plugin meta data ("xcb")
QFactoryLoader::QFactoryLoader() checking directory path "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/bin/platforms" ...
loaded library "/nix/store/1gm0qdnnv1pbcqnhn5021fxmwdlpjgv9-mathpix-snipping-tool-03.00.0072-extracted/usr/plugins/platforms/libqxcb.so"
Authorization required, but no authorization protocol specified

qt.qpa.xcb: could not connect to display :0
qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.

[445140:445140:20250608,182743.537254:ERROR elf_image_reader.cc:116] no preferred header address
[445140:445140:20250608,182743.537338:ERROR process_reader_linux.cc:520] no module mappings 0x7eff6bdfc000
[445140:445140:20250608,182743.538244:ERROR elf_dynamic_array_reader.h:61] tag not found
[445140:445140:20250608,182743.538397:ERROR elf_dynamic_array_reader.h:61] tag not found
[445140:445140:20250608,182743.538479:ERROR elf_dynamic_array_reader.h:61] tag not found
[445140:445140:20250608,182743.538600:ERROR elf_dynamic_array_reader.h:61] tag not found
[445140:445141:20250608,182743.566550:ERROR http_transport_socket.cc:164] SSL_connect
[445140:445141:20250608,182743.566587:ERROR http_transport_socket.cc:570] SSLStream Initialize
```
